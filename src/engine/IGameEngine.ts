import { IGameData, IArtist, IRelease, IRecordLabel, IEquipment, IRadioStation, IChart, IContract, IExpense } from '../types';

export interface IGameEngine {
  getGameData(): IGameData;
  setGameData(data: IGameData): void;
  startSimulation(): void;
  stopSimulation(): void;
  createRelease(artistId: string, title: string, genre: string): IRelease;
  signArtist(artistId: string): boolean;
  trainArtist(artistId: string, training_type: string): boolean;
  purchaseEquipment(equipmentId: string): boolean;
  negotiateContract(artistId: string, contractData: Partial<IContract>): boolean;
  promoteRelease(releaseId: string, radioStationId: string, budget: number): boolean;
}
